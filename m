From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Fri, 27 Jan 2017 19:43:28 +0000
Message-ID: <22211.c275756008@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-275756008
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not saying the snapshot should get bigger, just that the default disk mappings in the AMI are larger. There are two quantities here:

1. The size of the EBS volume we create the snapshot from, which is a _lower bound_ on the final EBS volume size
2. The size of the EBS volume mapping (metadata) we add to the AMI specification

I'm saying to change #2, which doesn't prevent you from shrinking it if you want.
