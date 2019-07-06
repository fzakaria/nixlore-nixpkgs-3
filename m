From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support libGL in non-NixOS Nixpkgs
Date: Sat, 06 Jul 2019 08:31:37 +0000
Message-ID: <62169.c508908105@nixpkgs.nixlore.dev>
In-Reply-To: <62169@nixpkgs.nixlore.dev>
References: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169#issuecomment-508908105
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the only approach that would really solve the entire issue is to make the dynamic linker work in the following ways when `dlopen`ing a driver library from the host FHS world:
1) Loaded NixOS libraries do not satisfy dependencies of FHS libraries, except libc.
2) Loaded FHS libraries do not satisfy dependencies of NixOS libraries (only the library loaded from dlopen can be directly used).
3) FHS-based default library paths and `ld.so.cache` are used.

I think that getting #45105 to work could allow implementing this, possibly even without glibc code changes. The reason is that when libraries are linked by absolute path, they do not satisfy dependencies that are not absolute (not sure about the reverse, I hope that holds too). The libc exception could be implemented by not linking libc with an absolute path but still relying on `RUNPATH`.
