From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Single quoutes in gstreamer wrapper prevent evaluation of profile plugins path search
Date: Mon, 07 Oct 2019 08:25:00 +0000
Message-ID: <70525.c538892015@nixpkgs.nixlore.dev>
In-Reply-To: <70525@nixpkgs.nixlore.dev>
References: <70525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70525#issuecomment-538892015
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quote issue was fixed in 9b7742eefc70b94c85c5942f2e4dc52a5b5f5cef

However `gst_all_1` sets `GST_PLUGIN_SYSTEM_PATH` instead of `GST_PLUGIN_SYSTEM_PATH_1_0` which makes the setup ineffective. Using the correct variable I'm able to find the pulseaudio plugin.

Edit: Note that the variable name is only a problem if the environement contains `GST_PLUGIN_SYSTEM_PATH_1_0`, else gstreamer-1 will happily use provided path.
