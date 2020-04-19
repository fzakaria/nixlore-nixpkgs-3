From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_vscode-utils/vscodeEnv:_add_vscodeWithConfigu?= =?utf-8?q?ration,_vscodeExts2nix_a=E2=80=A6?=
Date: Sun, 19 Apr 2020 16:17:33 +0000
Message-ID: <76427.c616173629@nixpkgs.nixlore.dev>
In-Reply-To: <76427@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427#issuecomment-616173629
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti , @zimbatm  thanks guys for looking at it :).
while this PR was waiting to the evaluation I copied the code as a new repo (https://github.com/countoren/VSCodeEnv) and updated a bit more one of the main things was to be able to "ignore" global configuration of VSCode (this is to have more guaranties of the configurations)  by moving vscode data folder to the tmp folder (instead of user folder) and symlink the user configuration files there to the project's one(which are overwritten from nix).
I am not sure if I should bring this feature before we merge or should we just look at this version first.

Another thing that I would like to solve here is the sudo that is done in order to keep the .vscode-exts folder in sync by removing non-nix-declared extensions, 
I'm not 100% sure it is needed because the folder should be created by the user that runs the wrapper (code executable) but I had some problem with it so I added it but it could be due to something else I was missing.
