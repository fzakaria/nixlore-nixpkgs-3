From: "mrschyte" <mrschyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Mon, 04 May 2020 22:18:49 +0000
Message-ID: <83920.c623737931@nixpkgs.nixlore.dev>
In-Reply-To: <83920@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#issuecomment-623737931
X-GitHub-Login: mrschyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion the presence of vmx should be autodetected. The check can be as simple as grep 'flags.*vmx' /proc/cpuinfo. It is possible to enable nested virtualization with kvm and vmx may be needed for some use cases.
