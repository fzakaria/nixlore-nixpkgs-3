From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera crashes when saving an image
Date: Sun, 07 Oct 2018 10:50:43 +0000
Message-ID: <47968.c427643650@nixpkgs.nixlore.dev>
In-Reply-To: <47968@nixpkgs.nixlore.dev>
References: <47968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47968#issuecomment-427643650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, you need to add `wrapGAppsHook` to Opera’s `nativeBuildInputs`. In the future, we may hard-code the schemas paths to libraries, which would allow us to drop the wrapper, but for now, it is necessary.
