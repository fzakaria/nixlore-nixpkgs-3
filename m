From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 18 Mar 2025 09:53:13 +0000
Message-ID: <67576.c2732406438@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2732406438
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Applied your changes after skimming the upstream diffs:

- https://github.com/GNOME/babl/compare/BABL_0_1_110...BABL_0_1_112
- https://gitlab.gnome.org/GNOME/gegl/-/compare/GEGL_0_4_54...GEGL_0_4_56
- https://github.com/GNOME/gimp/compare/GIMP_3_0_0_RC1...GIMP_3_0_0_RC2

The main thing that remains is going through the plug-ins and checking if they work or marking them as broken. (Or updating them if a new version is available.)

**Edit:** It looks like GIMP now starts much slower for me (20+ seconds compared to 3 on GIMP 2, most of the time appears to be stuck on loading gradients, need to investigate)
