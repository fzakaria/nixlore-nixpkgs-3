From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avldrums: 0.3.5 -> 0.4.0
Date: Mon, 28 Oct 2019 07:52:19 +0000
Message-ID: <72127.c546830771@nixpkgs.nixlore.dev>
In-Reply-To: <72127@nixpkgs.nixlore.dev>
References: <72127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72127#issuecomment-546830771
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM; for comparison, here's the tree of another set of lv2 plugins:
```
├── lib
│   └── lv2
│       ├── balance.lv2
│       │   ├── balance.so
│       │   ├── balance.ttl
│       │   ├── balanceUI.so
│       │   └── manifest.ttl
│       ├── controlfilter.lv2
│       │   ├── controlfilter.so
│       │   ├── controlfilter.ttl
│       │   ├── manifest.ttl
│       │   └── presets.ttl
│       ├── convo.lv2
│       │   ├── convoLV2.so
│       │   ├── convoLV2.ttl
│       │   └── manifest.ttl
│       ├── darc.lv2
│       │   ├── darc.so
│       │   ├── darc.ttl
│       │   ├── darcUI_gl.so
│       │   └── manifest.ttl
│       ├── dpl.lv2
│       │   ├── dpl.so
│       │   ├── dpl.ttl
│       │   ├── dplUI_gl.so
│       │   └── manifest.ttl
│       ├── fat1.lv2
│       │   ├── fat1.so
│       │   ├── fat1.ttl
│       │   ├── fat1UI_gl.so
│       │   └── manifest.ttl
│       ├── fil4.lv2
│       │   ├── fil4.so
│       │   ├── fil4.ttl
│       │   ├── fil4UI_gl.so
│       │   └── manifest.ttl
│       ├── matrixmixer.lv2
│       │   ├── manifest.ttl
│       │   ├── matrixmixer.so
│       │   ├── matrixmixer.ttl
│       │   └── matrixmixerUI_gl.so
│       ├── meters.lv2
│       │   ├── manifest.ttl
│       │   ├── meters_glui.so
│       │   ├── meters.so
│       │   └── meters.ttl
│       ├── mididebug.lv2
│       │   ├── manifest.ttl
│       │   ├── mididebug.so
│       │   └── mididebug.ttl
│       ├── midifilter.lv2
│       │   ├── manifest.ttl
│       │   ├── midifilter.so
│       │   ├── midifilter.ttl
│       │   └── presets.ttl
│       ├── midigen.lv2
│       │   ├── manifest.ttl
│       │   ├── midigen.so
│       │   └── midigen.ttl
│       ├── midimap.lv2
│       │   ├── manifest.ttl
│       │   ├── midimap.so
│       │   ├── midimap.ttl
│       │   └── presets.ttl
│       ├── mixtri.lv2
│       │   ├── manifest.ttl
│       │   ├── mixtri.so
│       │   ├── mixtri.ttl
│       │   └── mixtriUI_gl.so
│       ├── nodelay.lv2
│       │   ├── manifest.ttl
│       │   ├── nodelay.so
│       │   └── nodelay.ttl
│       ├── onsettrigger.lv2
│       │   ├── manifest.ttl
│       │   ├── onsettrigger.so
│       │   └── onsettrigger.ttl
│       ├── sisco.lv2
│       │   ├── manifest.ttl
│       │   ├── sisco.so
│       │   ├── sisco.ttl
│       │   └── siscoUI_gl.so
│       ├── spectra.lv2
│       │   ├── manifest.ttl
│       │   ├── spectra.so
│       │   ├── spectra.ttl
│       │   └── spectraUI_gl.so
│       ├── stepseq_s8n8.lv2
│       │   ├── manifest.ttl
│       │   ├── stepseq.so
│       │   ├── stepseq.ttl
│       │   └── stepseqUI_gl.so
│       ├── stereoroute.lv2
│       │   ├── manifest.ttl
│       │   ├── stereoroute.so
│       │   └── stereoroute.ttl
│       ├── testsignal.lv2
│       │   ├── manifest.ttl
│       │   ├── testsignal.so
│       │   └── testsignal.ttl
│       ├── tuna.lv2
│       │   ├── manifest.ttl
│       │   ├── tuna.so
│       │   ├── tuna.ttl
│       │   └── tunaUI_gl.so
│       └── xfade.lv2
│           ├── manifest.ttl
│           ├── xfade.so
│           └── xfade.ttl
└── share
    └── man
        └── man1
            ├── x42-darc.1.gz
            ├── x42-dpl.1.gz
            ├── x42-fat1.1.gz
            ├── x42-fil4.1.gz
            ├── x42-matrixmixer.1.gz
            ├── x42-meter.1.gz
            ├── x42-mixtri.1.gz
            ├── x42-scope.1.gz
            ├── x42-spectr.1.gz
            ├── x42-stepseq.1.gz
            └── x42-tuna.1.gz
```
What's more, avldrums.l2 is found by the programs that need to find it.
Am I overlooking something?
