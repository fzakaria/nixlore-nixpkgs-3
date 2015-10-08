From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5 multimediawidgets not working properly
Date: Thu, 08 Oct 2015 19:25:24 +0000
Message-ID: <10138.c146662390@nixpkgs.nixlore.dev>
In-Reply-To: <10138@nixpkgs.nixlore.dev>
References: <10138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10138#issuecomment-146662390
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here's a way to make it work:
```
GST_PLUGIN_PATH=$(for attr in gstreamer gst_plugins_base gst_plugins_good gst_plugins_bad gst_plugins_ugly; do printf "$(nix-build -A $attr '<nixpkgs>')/lib/gstreamer-0.10:"; done) ./camera
```
