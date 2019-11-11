From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos/ceph: port tests to python
Date: Mon, 11 Nov 2019 21:03:58 +0000
Message-ID: <73190.c552614886@nixpkgs.nixlore.dev>
In-Reply-To: <73190@nixpkgs.nixlore.dev>
References: <73190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73190#issuecomment-552614886
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, it's wasting cpu cycles in the `wait_for_monitor_prompt` method, because for some reason, there's nothing received.
