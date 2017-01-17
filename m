From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Tue, 17 Jan 2017 14:58:26 +0000
Message-ID: <21943.c273191613@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273191613
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc that's good to know, but it's still a major complication to datacenter design for stuff like this. Networking within a VPC is a world apart from opening up a VPN connection across providers and so on. It also just feels weird that we normally go to great lengths to make arbitrary builds "pure" and not rely on unnecessary global things, _unless_ it's code that we control that makes unnecessary global assumptions about owning a filesystem; in that case we wrap the whole thing in a VM and call it a day. It feels like a neat trick, but in many ways `runInLinuxVM` feels like a bit of a crutch that we should strive to avoid. It (arguably) simplifies one thing and massively complicates others, like running a virtualized datacenter 😄
