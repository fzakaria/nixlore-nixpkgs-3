From: "3rdPix" <3rdPix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Mon, 14 Jul 2025 19:38:43 +0000
Message-ID: <83770.c3070741254@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-3070741254
X-GitHub-Login: 3rdPix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not solve the full problem, but if someone else needs to work on a completely contained directory (like I did when I came across this issue), one ugly but useful approach is provided in:
```nix
with import <nixpkgs> {};
let
  database_directory_name = ".psql-db";
in 
mkShell {
  name = "psql shell";

  buildInputs = [
    postgresql
  ];

  shellHook = ''

# verify existing directory
start_from_scratch=1
if [[ -d ${database_directory_name} ]]; then
  echo "${database_directory_name} directory already exists."
  start_from_scratch=0
else
  echo "${database_directory_name} directory does not exists, creating one---"
  mkdir ${database_directory_name}
fi

# set realpath
PGDATA="$(realpath ${database_directory_name})"

# start database cluster in the provided directory
if [[ $start_from_scratch == 1 ]]; then
  initdb --pgdata=$PGDATA -c "unix_socket_directories=$PGDATA" > /dev/null
fi

# check if the server is running (maybe from a previous shell still open)
IStartedItAll=0
pg_ctl --pgdata=${database_directory_name} status > /dev/null
if [[ $? == 0 ]]; then
  echo "Server already running, skipping this step"
else
  echo "Trying to start the server"
  pg_ctl --pgdata=$PGDATA -l "$PGDATA/logfile" start
  if [[ $? == 0 ]]; then
    IStartedItAll=1
  fi
fi

# tricky alias to stop psql from searching in /run/postgresql
alias psql="psql --host=$PGDATA"

# export env variable for other commands (so as to run pg_ctl without specifying host)
export PGDATA=$PGDATA

# close server on exitting shell (if this was the shell that started it)
trap "
  if [[ $IStartedItAll == 1 ]]; then
    echo \"Closing server...\"
    pg_ctl --pgdata=${database_directory_name} stop
  else
    echo \"Exitting without closing the server\"
  fi" EXIT

  '';
}
```
This allows to start the nix-shell to work with psql without having system-wide psql and avoiding the problems of "/run/postgresql" or "/tmp/..." not existing while also making sure only one of the opened shells starts the server (and only one closes it). This should allow to run `pg_ctl status` or `psql` out-of-the-box without messing with the arguments. This assumes there is no directory with the name provided in `database_directory_name` **unless** that directory was created by this very script.
