From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Fri, 21 Oct 2016 04:53:41 +0000
Message-ID: <19698.c255293224@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255293224
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've reproduced this now. I'm fairly sure it's caused by da36847d925058fd86f027b64cc712c57be11ad8. With that commit, building a NixOS system with grsecurity fails, reverting it fixes the problem. cc @cstrahan
