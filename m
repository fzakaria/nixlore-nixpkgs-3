From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.runCommand: passAsFile (buildCommand can be very long)
Date: Fri, 10 Jun 2016 13:42:43 +0000
Message-ID: <15803.c225185111@nixpkgs.nixlore.dev>
In-Reply-To: <15803@nixpkgs.nixlore.dev>
References: <15803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15803#issuecomment-225185111
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The escaping logic is just what seems cleaner with `.`, I think. My conception of `.` is like pasting the lines in-place. The cat-eval is like this IMHO: first it reads the file, then expands variables in the string and then runs `eval` which does the variable expansion **again**.
