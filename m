From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Tue, 13 Feb 2018 17:29:24 +0000
Message-ID: <34387.c365341308@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-365341308
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general it seems best to separate the big parts into separately built derivations.  They are often some kind of data that can be "built" cheaply but take lots of space, i.e. suitable not to have binaries and let them build locally.  I don't know if this is the case, and sometimes it's complicated to plug those parts together afterwards (via a wrapper or something).
