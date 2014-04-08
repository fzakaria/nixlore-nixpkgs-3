From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Tue, 08 Apr 2014 19:07:53 +0000
Message-ID: <2159.c39888709@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39888709
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with these types of settings (`faacSupport`) is that overriding them leads to lots of local rebuilds. In case of gstreamer this means all of kde and libreoffice will be custom-built locally every time some dependency changes. Of course people can choose to not to override and just use the default as a (kde/libreoffice)dependency and use some deep override trick to build their mediaplayer/video-editor with a copy of gstreamer that does enable `faacSupport`. Of course having multiple copies around is a bit silly.

I want to stress once more that gst-plugins-bad is licensed LGPL2+, which is a libre license.
Your conditional license change therefore is somewhat odd.

I do agree on having a project-wide goal regarding liberties, licenses and patents. My comment was related to recalling the recent freetype discussion that mentioned "we don't care about patents by default. people who do should have an easy toggle though". Of course licenses are something different, so we should ask @edolstra what he thinks. Personally, I would draw the line with licenses that don't allow redistribution. `libreOnly` would be a nice option to have, but probably not as a default.
