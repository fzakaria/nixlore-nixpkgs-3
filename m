From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion3: groff -> mandoc & fix build
Date: Tue, 20 Sep 2016 05:39:34 +0000
Message-ID: <18746.c248206525@nixpkgs.nixlore.dev>
In-Reply-To: <18746@nixpkgs.nixlore.dev>
References: <18746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18746#issuecomment-248206525
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our default groff depends only on stdenv + perl, either of which cause huge rebuilds whenever they change, so I'm unconvinced that a switch to mandoc would help much in keeping rebuilds down. Nor am I convinced that groff greatly bloats the system closure (groff itself adds ~8MB, ~20MB if you include the doc output, the remaining stuff will be in your system closure anyway).
