From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel configuration
Date: Wed, 18 Sep 2019 11:37:42 +0000
Message-ID: <69014.c532645428@nixpkgs.nixlore.dev>
In-Reply-To: <69014@nixpkgs.nixlore.dev>
References: <69014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69014#issuecomment-532645428
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with this is that there is no way to validate the kernel feature requirements specified by modules. For example, if a module requires BPF but doesn't declare it, it will still work correctly if BPF is enabled by some other module.
