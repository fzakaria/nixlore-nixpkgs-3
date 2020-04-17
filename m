From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Fri, 17 Apr 2020 07:15:09 +0000
Message-ID: <83920.c615084829@nixpkgs.nixlore.dev>
In-Reply-To: <83920@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#issuecomment-615084829
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But as I see you had issues, as your build requires nested virtualization? I think CPU should default to qemu default, as this is most compatible, and then passing additional required cpu features. Looks like what we need is avx and vmx extensions. I was thinking to make improved pull request with support for these optional CPU features. @volth What do you think would be sane default and which additional CPU features are needed?
