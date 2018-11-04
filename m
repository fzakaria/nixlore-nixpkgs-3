From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Sun, 04 Nov 2018 20:51:03 +0000
Message-ID: <49683.c435704708@nixpkgs.nixlore.dev>
In-Reply-To: <49683@nixpkgs.nixlore.dev>
References: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683#issuecomment-435704708
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is that three files need to be suid to run properly as non-root:

```
libexec/singularity/bin/action-suid
libexec/singularity/bin/mount-suid
libexec/singularity/bin/start-suid
```

These cannot be installed at SUID by the package as the nix store does not allow the SUID flag. This is usually handled with security.wrappers in configuration.nix.
