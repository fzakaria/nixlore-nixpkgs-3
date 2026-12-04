From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Fri, 04 Dec 2026 21:30:10 +0000
Message-ID: <596488.c7424763256@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7424763256
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204213010.D-TEqpnSzxnpdTKlUo6NI89kpivkAzQop2m_8II3c5Q@z>

> https://github.com/NixOS/nixpkgs/pull/519111 compiles the Metal shaders with metal and metallib from darwin.xcode, which is a requireFile. Another attempt was to compile .metal to .air just through the OS's Metal compiler service, but that step requires sandbox = false, so regardless of which ways, shader compilation remains quite "meh".

Can we compile them offline and bundle the compiled files with the derivation? My concern with using the OS service is whether the compiled shaders are specific to the build machine’s GPU (meaning ones built on an M5 may not work on an M1). Though maybe for DXMT, that won’t matterin practice.
