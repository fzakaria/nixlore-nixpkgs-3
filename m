From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: building does not find qt5
Date: Tue, 20 Sep 2016 18:42:57 +0000
Message-ID: <18796.c248394019@nixpkgs.nixlore.dev>
In-Reply-To: <18796@nixpkgs.nixlore.dev>
References: <18796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18796#issuecomment-248394019
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have tested. It builds all applications but the GUI version. I did not saw immediately that the GUI version was not there. Current version in unstable NixOS also has this issue.

Probably the issue is a consequence of changes in the way QT applications are built in NixOS. It seems that most QT applications now are built with specialized QT hooks in the nix expression. But `mkvtoolnix` uses `drake` as a building helper. I do not know how to make one aware of the other.

Maybe someone more knowledgeable than me on QT and Ruby may help with this issue.

cc @bbenoist @qknight @ttuegel
