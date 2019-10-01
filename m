From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Tue, 01 Oct 2019 06:17:35 +0000
Message-ID: <68135.c536884779@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-536884779
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know if this release also fixes the problematic `TestGCSys` test? https://github.com/golang/go/commit/aae0b5b0b26bf4fd26cad0111535d703691a9083 supposedly should have fixed it, but when trying it on top of 1.12.9 it still didn't seem to work. Maybe someone could give it a run on ofBorg for i686 and aarch64 (though supposedly people observed this on x86_64 too, but I have not seen such failures on our infra or locally)
 
Also see https://github.com/NixOS/nixpkgs/pull/69359

Edit: The release does not contain this particular commit, but probably still worth checking for this issue. We might need to decide what to do about this test if it still persists.
