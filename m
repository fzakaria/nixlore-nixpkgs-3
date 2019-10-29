From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 22:11:57 +0000
Message-ID: <72029.c547652371@nixpkgs.nixlore.dev>
In-Reply-To: <72029@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#issuecomment-547652371
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `tss{User,Group}`: I think configurable user/group makes sense where there's a reason to change it, such as when the service creates files which need to be owned by the main system user. In this case however I can't see this being necessary. If at some later point we discover that this indeed needs to be configurable I'll be happy to merge additional options for it.
- `applyUdevRules`: Can you explain how you arrived at these udev rules? I don't quite get what they do, and also what `tmp` and `tmprm` are used for and when they're needed. I think usually permissions to devices are handled with a group users can add themselves to to allow them to use it, why is this not the case for `tmp` but for `tmprm`?
- `setEnvironmentVariables`: Alright that sounds reasonable. Though why should the rm never influence TPM applications implicitly?
