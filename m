From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Wed, 12 Oct 2016 00:02:17 +0000
Message-ID: <14404.c253082095@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-253082095
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Is a module really the right way to make the layers visible? Since they're not used by default, I feel like they should just be directly installed in e.g. `/run/current-system/sw/share/vulkan/icd.d`, and the loader patched to use `XDG_DATA_DIRS` if it doesn't already.
