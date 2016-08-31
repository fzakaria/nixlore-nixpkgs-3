From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Stage 1 boot broken for build-vm
Date: Wed, 31 Aug 2016 13:34:59 +0000
Message-ID: <18159.c243765439@nixpkgs.nixlore.dev>
In-Reply-To: <18159@nixpkgs.nixlore.dev>
References: <18159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18159#issuecomment-243765439
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because we force-override filesystems for VMs. Because we now set special filesystems in common `fileSystems` attribute set, they are overriden and no special filesystems are mounted. It's a miracle it goes through stage 1 ~_^.

I guess I'll fix this by adding `boot.specialFileSystems` and moving them there...

EDIT: Oh, it _is_ failing in stage 1 -- I got confused.
