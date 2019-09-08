From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pulseaudio: build with meson
Date: Sun, 08 Sep 2019 17:51:49 +0000
Message-ID: <68313.c529226379@nixpkgs.nixlore.dev>
In-Reply-To: <68313@nixpkgs.nixlore.dev>
References: <68313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68313#issuecomment-529226379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the error

```
Undefined symbols for architecture x86_64:
  "_AbsoluteToNanoseconds", referenced from:
      _pa_rtclock_age in pulsecore_core-rtclock.c.o
      _pa_rtclock_get in pulsecore_core-rtclock.c.o
      _pa_rtclock_from_wallclock in pulsecore_core-rtclock.c.o
      _pa_timeval_rtstore in pulsecore_core-rtclock.c.o
  "_libintl_bind_textdomain_codeset", referenced from:
      _pa_init_i18n in pulsecore_i18n.c.o
  "_libintl_bindtextdomain", referenced from:
      _pa_init_i18n in pulsecore_i18n.c.o
  "_libintl_dgettext", referenced from:
      _pa_format_info_snprint in pulse_format.c.o
      _pa_channel_position_to_pretty_string in pulse_channelmap.c.o
      _pa_channel_map_snprint in pulse_channelmap.c.o
      _pa_channel_map_to_pretty_name in pulse_channelmap.c.o
      _pa_sample_spec_snprint in pulse_sample.c.o
      _pa_bytes_snprint in pulse_sample.c.o
      _pa_cvolume_snprint in pulse_volume.c.o
      ...
  "_libintl_newlocale", referenced from:
      _pa_atod in pulsecore_core-util.c.o
  "_libintl_setlocale", referenced from:
      _pa_init_proplist in pulsecore_proplist-util.c.o
  "_pa_poll", referenced from:
      _pa_autospawn_lock_acquire in pulsecore_lock-autospawn.c.o
```

and some web search points me to underlinking.

https://github.com/d5/node.native/issues/8#issuecomment-6379868

The libintl linking might be fixed by just adding `libintl` to `buildInputs` (it should be no-op on glibc), not sure if PulseAudio also needs to link it explicitly.

cc @NixOS/darwin-maintainers
