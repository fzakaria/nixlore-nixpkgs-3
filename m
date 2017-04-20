From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Thu, 20 Apr 2017 16:00:07 +0000
Message-ID: <23024.c295791555@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-295791555
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that now the original patch phase script is not run and hence the `add-nixos-support.patch` patch is not applied. That was the purpose of the call to `patchPhase`. This is not a recursion as @FRidh seems to have implied (one `patchPhase` is the name of a built-in shell script, the other is just the name of an attribute).
