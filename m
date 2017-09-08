From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start docker daemon in NixOS container
Date: Fri, 08 Sep 2017 11:50:44 +0000
Message-ID: <28659.c328082887@nixpkgs.nixlore.dev>
In-Reply-To: <28659@nixpkgs.nixlore.dev>
References: <28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28659#issuecomment-328082887
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You generally won't have enough capabilities inside a container to run docker due to namespace restrictions by the host kernel. This is by design and nothing we can influence. You'll have to use a virtual machine or run it on hardware.
