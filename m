From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The configure-from-EC2-userdata feature appears to have a rare race condition
Date: Wed, 15 Feb 2017 16:53:57 +0000
Message-ID: <22830.c280068267@nixpkgs.nixlore.dev>
In-Reply-To: <22830@nixpkgs.nixlore.dev>
References: <22830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22830#issuecomment-280068267
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I think the amazon-init implementation has been refactored since my initial commit adding it. I was originally (ugly I know) running an asynchronous loop in the stage2 boot script that waited for the network to come up, and only then retrieved the metadata from 169.254.169.254 and called `nixos-rebuild switch`. It appears to now retrieve the metadata synchronously in the initrd (which now has networking enabled) and the stage2 boot script doesn't do any more waiting for the network, so it seems quite possible that the `nixos-rebuild switch` invocation could happen before `network-online.target` gets reached. Does that make sense?
