From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add vscodeWithConfiguration, vscodeExts2nix, vscodeEnv
Date: Sun, 29 Dec 2019 02:51:41 +0000
Message-ID: <76624.c569468905@nixpkgs.nixlore.dev>
In-Reply-To: <76624@nixpkgs.nixlore.dev>
References: <76624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76624#issuecomment-569468905
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu I might not completely understand your comment(feel free to correct me) but in general:
vscode with extension installs the extensions in nix store, sometimes the extensions needs mutate files in the extension folder. base on the nix philosophy you don't want directories in the nix store to be altered. but you want to have to ability declaratively declare extensions that wont change or alter too. the problem here that vscode have in general 1 target extensions folder so in order to get the best of the both worlds(and to be able to use vscodeExts2nix which will get you the extensions that were chosen from vscode interface into a nix expression) you need to have an extensions folder that vscode could install new/update extensions into it.
