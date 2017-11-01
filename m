From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 19:47:58 +0000
Message-ID: <22211.c341219029@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341219029
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin AWS actually supports live resizing of EBS volumes but I don't know if NixOps exposes that. If you just go into the console and highlight your EBS volume, you'll see an option to change its size though. Then you'll want `resize2fs` on the machine and run that.

Agree on more general point though. It was a bit of a hack and the justification for it has gone away, so I think we should: 1) provide a sensible default size 2) do what you're saying about asking folks to be explicit.
