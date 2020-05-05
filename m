From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Tue, 05 May 2020 15:59:39 +0000
Message-ID: <83920.c624142643@nixpkgs.nixlore.dev>
In-Reply-To: <83920@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#issuecomment-624142643
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is already auto detected by qemu, but the thing is it can crash on different qemu/kvm (kernel) versions in some circumstances, like I had. I think extended CPU features should be explicitly enabled, as host CPU can vary and can result in unexpected behavior.
