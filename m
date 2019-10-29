From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 21:30:01 +0000
Message-ID: <72029.c547638041@nixpkgs.nixlore.dev>
In-Reply-To: <72029@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#issuecomment-547638041
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Regarding your comments on the different (configurable) options:

- `tssUser` / `tssGroup`: I'd almost say that we could hardcode `tss` in here, but AFAIK TPM software is pretty fragile, and while I haven't seen an example where `tss` doesn't work yet, I'd rather be prepared. Configurable users / groups are the norm across NixOS modules. Also, AFAIK `tss` is more of a convention than a standard here, so I'd rather leave it that way.
- `applyUdevRules`: The `udev` rules are sensible, but quite opinionated (only the `tss` user can access the device, only the group the resource manager, permissions, etc.). I could imagine a few very valid scenarios where a user would opt out of those, but instead configure their own.
- `setEnvironmentVariables`: Just enabling the userspace resource manager should never influence the behaviour of TPM applications implicitly. Setting the environment variables doesn't work for all TPM tools (just tpm2-tools and tpm2-pkcs11 for now), and changes the default behaviour to always use the userspace resource manager. That is why it's in default - despite being quite useful - disabled. There are many other ways a user might want to interface their TPM(s), and with multiple they could even opt in to use different resource managers. Unsetting some environment variables is not a solution here.

I thereby conclude, that unfortunately the complexity of this module cannot be reduced significantly without trade offs.
