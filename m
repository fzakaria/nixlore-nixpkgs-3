From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad permissions on /tmp in disk images we build
Date: Wed, 09 Aug 2017 14:09:53 +0000
Message-ID: <28055.c321266670@nixpkgs.nixlore.dev>
In-Reply-To: <28055@nixpkgs.nixlore.dev>
References: <28055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28055#issuecomment-321266670
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/modules/system/boot/stage-2-init.sh` already attempts to correct the situation:
````
mkdir -m 01777 -p /tmp
````

among other stuff. But IIRC mkdir doesn't change the permissions if the directory already exists (sigh).
