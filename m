From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile server v4
Date: Sat, 20 Dec 2014 19:56:27 +0000
Message-ID: <5395.c67747591@nixpkgs.nixlore.dev>
In-Reply-To: <5395@nixpkgs.nixlore.dev>
References: <5395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5395#issuecomment-67747591
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker and I just look through the code and it would be way to much trouble to get rid of seafile-admin file and do a service, the paths in seafile code are dependent on executables. Ccnet, seafile server and seahub packages would need to be merged into one derivation and patch C and Python code to set variables to point to data directories, logs, pids, configuration files, currently is meant to build/compile server, ccnet and seahub to one dir and have write permissions on dirs.
