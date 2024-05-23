From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS stage-1 xen modprobe errors
Date: Thu, 23 May 2024 08:07:29 +0000
Message-ID: <46881.c2126488976@nixpkgs.nixlore.dev>
In-Reply-To: <46881@nixpkgs.nixlore.dev>
References: <46881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46881#issuecomment-2126488976
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand _why_ the kernel driver succeeds to load on aarch64 and doesn't succeed to load on x86. 

But I don't think Modern AWS even uses Xen for disk access anymore.   The Nitro hypervisor exposes EBS volumes as NVME drivers to the host.   `/dev/xvd*` are aliases to `/dev/nvme*`

I think we can just remove this kernel module completely.
