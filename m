From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to set GTKLookAndFeel in Java (Swing) applications
Date: Tue, 14 Jun 2016 12:43:21 +0000
Message-ID: <12472.c225869124@nixpkgs.nixlore.dev>
In-Reply-To: <12472@nixpkgs.nixlore.dev>
References: <12472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12472#issuecomment-225869124
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that Java dynamically loads `libgtk-x11-2.0.so`, which it doesn't find on NixOS systems. Setting LD_LIBRARY_PATH to a directory that contains that file fixes the problem.

We should probably wrap at least the Java executable to set that LD_LIBRARY_PATH.
