From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix orca and re-add liblouis
Date: Thu, 25 Apr 2019 17:37:25 +0000
Message-ID: <60175.c486768523@nixpkgs.nixlore.dev>
In-Reply-To: <60175@nixpkgs.nixlore.dev>
References: <60175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60175#issuecomment-486768523
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I am getting the following in console on Orca startup:
> 
> ```
> ** (gst-plugin-scanner:25871): CRITICAL **: 22:34:14.805: Couldn't g_module_open libpython. Reason: /nix/store/kimimvhimclyfzlncpg36zjni3wn70nq-python3-3.7.3/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory
> 
> ** (gst-plugin-scanner:25871): CRITICAL **: 22:34:14.809: Couldn't g_module_open libpython. Reason: /nix/store/kimimvhimclyfzlncpg36zjni3wn70nq-python3-3.7.3/lib/python3.7/config-3.7m-x86_64-linux-gnu/libpython3.7m.so: cannot open shared object file: No such file or directory
> ```
> 
> Probably unrelated.

I think that might be because gst-python doesn't have python as a `buildInput`. You could try that. But yes, seems to be unrelated.
