From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix evaluation
Date: Sun, 03 Jan 2016 00:20:31 +0000
Message-ID: <12100.c168443667@nixpkgs.nixlore.dev>
In-Reply-To: <12100@nixpkgs.nixlore.dev>
References: <12100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12100#issuecomment-168443667
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga i get a lot of these when starting the compiled binary:

```
[ADM_mx_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/muxers/
[ADM_av_plugin] Cannot parse plugin
[ADM_ad_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/audioDecoder/
[ADM_ad_plugin] Cannot parse plugin
[ADM_av_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/audioDevices/
[ADM_av_plugin] Cannot parse plugin
[ADM_ae_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/audioEncoders/
[ADM_ae_plugin] Cannot parse plugin
[ADM_dm_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/demuxers/
[ADM_av_plugin] Cannot parse plugin
Unable to load [copyADM]: copyADM: cannot open shared object file: No such file or directory
[videoEncoder6]Symbol loading failed for copyADM
[ADM_ve6_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/videoEncoders/
[ADM_ve6_plugin] Cannot parse plugin
[ADM_ve6_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/videoEncoders//qt4
[ADM_ve6_plugin] Cannot parse plugin
[ADM_vf_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/videoFilters/
[ADM_vf_plugin] Cannot parse plugin
[ADM_vf_plugin] Cannot parse plugin
[ADM_vd6_plugin] Scanning directory /nix/store/zdwsih66r2pcid1kfqkrgcj6x4ysask7-avidemux-2.6.9/lib64/ADM_plugins6/videoDecoders/
[ADM_vd6_plugin] Cannot parse plugin
[ADM_ad_plugin] Scanning directory /home/exi/.avidemux6/plugins6/audioDecoder/
[ADM_ad_plugin] Cannot parse plugin
[ADM_vf_plugin] Scanning directory /home/exi/.avidemux6/plugins6/videoFilter/
[ADM_vf_plugin] Cannot parse plugin
[ADM_vf_plugin] Cannot parse plugin
```

I cannot open any video files with the compiled avidemux, it just says "Cannot find an demuxer for `[filename]`"
