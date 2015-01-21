From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Wed, 21 Jan 2015 07:32:17 +0000
Message-ID: <5878.c70795797@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70795797
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong: I didn't have plans for wrapping everything now, but it is an option. (I was thinking doing it lazily.)

Yes, wrapping some programs and some not will sometimes result in bad user experience. (But having the some programs not work at all is also bad user experience.)

An alternative to this pull-request is bringing back a global $GST_PLUGIN_SYSTEM_PATH_1_0 in NixOS. But this time use the versioned (*_1_0) variable so that it doesn't cause conflict with gstreamer-0.10. That would improve user experience, at least on NixOS.
