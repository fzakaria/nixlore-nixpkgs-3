From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtmultimedia broken on darwin by gstreamer update
Date: Mon, 23 Apr 2018 18:28:23 +0000
Message-ID: <39289.c383675908@nixpkgs.nixlore.dev>
In-Reply-To: <39289@nixpkgs.nixlore.dev>
References: <39289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39289#issuecomment-383675908
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like conditionalizing builds like that for no good reason

Oops! I didn't realize that. There is kind of a good reason in this case though. Not all of the plugins are necessary and most likely unused downstream. Cdparanoia and Xlib plugins were probably never used by Darwin apps anyway (see https://github.com/GStreamer/gst-plugins-base/blob/6a3640f36739c9869beaf05e83136e44492023e3/REQUIREMENTS).

Feel free to modify it though.
