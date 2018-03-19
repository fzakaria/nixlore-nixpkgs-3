From: "benkolera" <benkolera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Wrapper & Chromium have a very limited mime type list
Date: Mon, 19 Mar 2018 21:36:00 +0000
Message-ID: <37366.c374387962@nixpkgs.nixlore.dev>
In-Reply-To: <37366@nixpkgs.nixlore.dev>
References: <37366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37366#issuecomment-374387962
X-GitHub-Login: benkolera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That list appears to be the list of mime types that are linked to being opened by a web browser. Say when you xdg-open a html file in a terminal or click a file in your file browser.

This is a little different, isn't it? The information the browser needs is information for a linking of *all* file extensions and mime types, not just the mime types that are setup to be opened by a browser. The thing is, my xdg-mime query shows that the system does know what which mime type an xlsx is (and xdg-open knows how to open it with libre office) but the browser just cannot find this information from NixOS (firefox is looking at /etc/mime.types at least and I'm not sure where chromium is looking).

This is an issue for anyone in NixOS Chrome or firefox uploading files to a web application which does some kind of javascript checking of the file type before uploading if the type of file isn't something a browser cares about like images/html/txt/pdf/etc. It may well be because I do not have a DE either and the browsers are expecting to be able to talk to some other file or api that isn't present / populated on my pure XOrg + XMonad system.

If we don't have any ideas, I may setup a separate setup with GNOME 3 or something and see if that makes any difference. I'm not actually sure whether the other DEs use xdg entirely or whether they mix in their own stuff for file extensions.

We need to figure out where the browsers source this information and whether it's configurable enough to weave in from Nix. If no one has any ideas, I can do the detective work in the gecko/chromium code bases if people want.

As per https://help.ubuntu.com/community/AddingMimeTypes, the mime.types file has lines that look like the the following (and seems to be a fairly large list and not tied to file-program associations [I got a mime.types file off a ubuntu server and it still had xlsx even without any office apps]). Given that that article seems to suggest that there are multiple unrelated sources of this information (/etc/mime.types vs  /usr/share/mime/) I guess that it's not surprising that FF and Chromium are different for sourcing this list from the system.

Sample mime.types lines:
application/x-python-code                       pyc pyo
text/x-python                                           py
