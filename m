From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo DBus configuration
Date: Fri, 17 Feb 2017 10:18:44 +0000
Message-ID: <22864.c280611810@nixpkgs.nixlore.dev>
In-Reply-To: <22864@nixpkgs.nixlore.dev>
References: <22864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22864#issuecomment-280611810
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sed would be much more difficult now that we transform upstream XML instead of just inserting strings into our own in pre-defined places (like we did). Complex changes of XML with regexes (filtering `<includedir>`s and `<servicedir>`s) seems like even worse case of [parsing HTML with them](http://stackoverflow.com/a/1732454/6926586) to me...
