From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SRT support for gstreamer
Date: Mon, 21 Jan 2019 02:16:37 +0000
Message-ID: <54380.c455928334@nixpkgs.nixlore.dev>
In-Reply-To: <54380@nixpkgs.nixlore.dev>
References: <54380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54380#issuecomment-455928334
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my records: With the upgrade to `gstreamer-1.15.1` in #54398, running the [example](https://www.collabora.com/news-and-blog/blog/2018/02/16/srt-in-gstreamer/)
```
gst-launch-1.0 v4l2src ! video/x-raw, height=1080, width=1920 ! videoconvert ! x264enc tune=zerolatency ! video/x-h264, profile=high ! mpegtsmux ! srtserversink uri=srt://:8888/
```
now results in:
```
Setting pipeline to PAUSED ...
Caught SIGSEGV
Spinning.  Please run 'gdb gst-launch-1.0 17122' to continue debugging, Ctrl-C to quit, or Ctrl-\ to dump core.
```
`sudo gdb /nix/store/nqclksqfvhy4w9pkd6c5dw6283rrsisl-gstreamer-1.15.1-dev/bin/.gst-launch-1.0-wrapped 17122` shows:
```
(gdb) bt
#0  0x00007f7fc24db318 in nanosleep () from /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/libpthread.so.0
#1  0x00007f7fc29d47af in g_usleep () from /nix/store/8q73aw4x32izb0gvzadjvj3a298bbwyy-glib-2.58.2/lib/libglib-2.0.so.0
#2  0x0000000000405592 in fault_handler_sighandler ()
#3  <signal handler called>
#4  0x00007f7fc2266e98 in __strchr_avx2 () from /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/libc.so.6
#5  0x00007f7fbea205c7 in g_inet_socket_address_new_from_string () from /nix/store/8q73aw4x32izb0gvzadjvj3a298bbwyy-glib-2.58.2/lib/libgio-2.0.so.0
#6  0x00007f7fbc285516 in gst_srt_object_open_full () from /nix/store/k3qilja4304q8s5xv6qp2bsvclhnjnbs-gst-plugins-bad-1.15.1/lib/gstreamer-1.0/libgstsrt.so
#7  0x00007f7fbc287958 in gst_srt_sink_start () from /nix/store/k3qilja4304q8s5xv6qp2bsvclhnjnbs-gst-plugins-bad-1.15.1/lib/gstreamer-1.0/libgstsrt.so
#8  0x00007f7fbfb444c5 in gst_base_sink_change_state () from /nix/store/jbp0y7lgx3h711hg6py979q35sygqa8k-gstreamer-1.15.1/lib/libgstbase-1.0.so.0
#9  0x00007f7fc2cf05ae in gst_element_change_state () from /nix/store/jbp0y7lgx3h711hg6py979q35sygqa8k-gstreamer-1.15.1/lib/libgstreamer-1.0.so.0
#10 0x00007f7fc2cf0ce9 in gst_element_set_state_func () from /nix/store/jbp0y7lgx3h711hg6py979q35sygqa8k-gstreamer-1.15.1/lib/libgstreamer-1.0.so.0
#11 0x00007f7fc2ccc572 in gst_bin_change_state_func () from /nix/store/jbp0y7lgx3h711hg6py979q35sygqa8k-gstreamer-1.15.1/lib/libgstreamer-1.0.so.0
#12 0x00007f7fc2cf05ae in gst_element_change_state () from /nix/store/jbp0y7lgx3h711hg6py979q35sygqa8k-gstreamer-1.15.1/lib/libgstreamer-1.0.so.0
#13 0x00007f7fc2cf0ce9 in gst_element_set_state_func () from /nix/store/jbp0y7lgx3h711hg6py979q35sygqa8k-gstreamer-1.15.1/lib/libgstreamer-1.0.so.0
#14 0x0000000000404289 in main ()
```
Probably not a packaging problem though.
