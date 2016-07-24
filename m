From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pitivi: 0.95 -> 0.96 (fixes startup error)
Date: Sun, 24 Jul 2016 17:56:49 +0000
Message-ID: <17228.c234791652@nixpkgs.nixlore.dev>
In-Reply-To: <17228@nixpkgs.nixlore.dev>
References: <17228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17228#issuecomment-234791652
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, it does find the .gep files. One step closer to the problem is `.../pitivi/proxy/utils.py`:

```
    def __getEncodingProfile(self, encoding_target_file, asset=None):
        [...]
        for profile in encoding_profile.get_profiles():
            print("  testing profile %s" % profile)
            if not Gst.ElementFactory.list_filter(
                Gst.ElementFactory.list_get_elements(
                    Gst.ELEMENT_FACTORY_TYPE_ENCODER, Gst.Rank.MARGINAL),
                    profile.get_format(), Gst.PadDirection.SRC, False):
                return None
            if not Gst.ElementFactory.list_filter(
                Gst.ElementFactory.list_get_elements(
                    Gst.ELEMENT_FACTORY_TYPE_DECODER, Gst.Rank.MARGINAL),
                    profile.get_format(), Gst.PadDirection.SINK, False):
                return None
        [...]
        return encoding_profile
```

It should not `return None` here, but it does. Need to dig into those `Gst.ElementFactory` methods. 

GStreamer sanity check, GST_PLUGIN_SYSTEM_PATH_1_0 is set for pitivi:

```
GST_PLUGIN_SYSTEM_PATH_1_0=    # changed ':' to '\n' for readability
/nix/store/1bkf9swjmfra03vmhwa90jhdnwdbg2lr-gst-transcoder-1.8.0/lib/gstreamer-1.0
/nix/store/wl3g0g2wywrsqz1fj5n64pajqp76m50j-gstreamer-1.8.2/lib/gstreamer-1.0
/nix/store/basxahsaxl6p1prw8k07dqqkmshpw6y2-gst-plugins-base-1.8.2/lib/gstreamer-1.0
/nix/store/v0cmmm2pv5wzz323hns6hh62kcwpm54x-gnonlin-1.4.0/lib/gstreamer-1.0
/nix/store/754m2lkpx0cmphsjr8pga693xx206rjp-gstreamer-editing-services-1.8.2/lib/gstreamer-1.0
/nix/store/kvvwm48rcgxygjlyy5c8fqy3zin48rdy-gst-plugins-good-1.8.2-dev/lib/gstreamer-1.0
/nix/store/5p1a53hprnrjxyqipx70jvd0zyynl0sl-gst-plugins-good-1.8.2/lib/gstreamer-1.0
/nix/store/g1s53anvl6l330bx08178c499axiyb3m-gst-plugins-bad-1.8.2/lib/gstreamer-1.0
/nix/store/40sab22zh86gr3x9mpjhbaiczbz3ywc8-gst-plugins-ugly-1.8.2/lib/gstreamer-1.0
/nix/store/qsjdsc127g1ys1awh10b6nsx5xzmp859-gst-libav-1.8.2/lib/gstreamer-1.0
/nix/store/q5hhsqff1cxb9gmmcxvbh7hcqvffi725-gst-validate-1.8.2/lib/gstreamer-1.0
/nix/store/zwns8xkm8clybhqg874ar7agmkbyvjc4-gst-python-1.8.1/lib/gstreamer-1.0
```

Noticing that gst-python is 1.8.1 instead of 1.8.2 like the rest of GStreamer.
