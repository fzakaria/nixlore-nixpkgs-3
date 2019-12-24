From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio2: 2.0.12 -> 2.1.9.0
Date: Tue, 24 Dec 2019 23:50:53 +0000
Message-ID: <76358.r336278981@nixpkgs.nixlore.dev>
In-Reply-To: <76358@nixpkgs.nixlore.dev>
References: <76358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76358#pullrequestreview-336278981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay: https://github.com/OpenImageIO/oiio/compare/Release-2.0.12...Release-2.1.9.0#diff-8b1c3fd0d4a6765c16dfd18509182f9d
- There are some new dependencies (e.g. HEIF/HEIC support) but I guess we can add them when somebody needs them.
- They revamped their CMake build system
    - Checked that `.pc` file contains correct multi-output paths. Looks okay.
        - Version field is broken though. Upstream issue: https://github.com/OpenImageIO/oiio/issues/2440
    - Tried to check that cmake modules contain correct paths. Does not look like it since the newly added `$dev/lib/cmake` does not contain any reference to `$out`. But we would need to try to link to it using CMake to be sure :nauseated_face: And I doubt it worked before since there was only `$out/share/cmake/Modules/FindOpenImageIO.cmake`, which did not contain `$dev` refs.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
