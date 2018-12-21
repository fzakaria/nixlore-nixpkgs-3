From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtwebkit: fix build on Darwin
Date: Fri, 21 Dec 2018 14:48:30 +0000
Message-ID: <50521.c449407319@nixpkgs.nixlore.dev>
In-Reply-To: <50521@nixpkgs.nixlore.dev>
References: <50521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50521#issuecomment-449407319
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau 
The `name` attribute for our qtwebkit is a bit confusing. So `qt59.qtwebkit` does build [1], but `qt511.qtwebkit` is used by pyqt5 and it is broken [2]. I expect that it will become harder and harder to maintain working `qtwebkit` in the future. The #51846 is a step towards phasing out QtWebKit from the python applications.

[1] https://hydra.nixos.org/job/nixpkgs/trunk/qt59.qtwebkit.x86_64-darwin
[2] https://hydra.nixos.org/job/nixpkgs/trunk/qt511.qtwebkit.x86_64-darwin
