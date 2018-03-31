From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Sat, 31 Mar 2018 10:23:49 +0000
Message-ID: <38028.c377682877@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377682877
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 The issue happens when some dependency also depends on `poppler-qt5`. It would not get overridden and the two `poppler-qt` packages would clash. I do not think it is much of a problem, though, using a global overlay will work in most cases.
