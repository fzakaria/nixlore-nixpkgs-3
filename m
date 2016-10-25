From: "endian0A" <endian0A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Metasploit Update -- 3.3.1 -> 4.12.5
Date: Tue, 25 Oct 2016 18:24:33 +0000
Message-ID: <16256.c256124872@nixpkgs.nixlore.dev>
In-Reply-To: <16256@nixpkgs.nixlore.dev>
References: <16256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16256#issuecomment-256124872
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip!

However, and if I remember this thread correctly, when building a package you cannot utilize gem fully as a manager when building a new package for NixOS.  The problem is that, at least at the time, gem dependancy resolution was really bad with NixOS.

Yep.  You can install anything that you want in any context, but if you actually build a package, most of the gem managers couldn't support the correct passing of build options.

Hope most of that is fixed by now as there are some very complex Ruby apps that needed to be built under very specific conditions.

I found where the build variables were getting dropped in the build process and coded around it.  Unless you really feel like patching MSF and dealing with core issues, please, give it your best shot and I can assist.
