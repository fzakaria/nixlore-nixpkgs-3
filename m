From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Permission denied' error when 'postBuild' script create file in '$out/share/bash-completion/completions/'
Date: Sun, 02 Feb 2020 19:51:15 +0000
Message-ID: <78990.c581170295@nixpkgs.nixlore.dev>
In-Reply-To: <78990@nixpkgs.nixlore.dev>
References: <78990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78990#issuecomment-581170295
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A solution I can think of is to move the bash completion generation into its own derivation. Something along the lines of:
```
runCommand "rclone-bash-completion" { buildInputs = [ rclone ]; } ''
  mkdir -p "$out"/share/bash-completion/completions/
  rclone genautocomplete bash "$out"/share/bash-completion/completions/rclone
''
```
Or it might be that this really ought to be done in the `rclone` itself, then you could contribute the completion generation functionality to nixpkgs for all users to use.
