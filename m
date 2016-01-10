From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/56] qutebrowser: make youtube work again
Date: Sun, 10 Jan 2016 10:43:10 +0000
Message-ID: <12295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12295
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upgrading PyQt to 5.5 #12213, visiting a youtube video in qutebrowser made it segfault.  This happened because qutebrowser was still using Qt plugins from version 5.4.  In addition the new Qt version also requires newer gstreamer plugins.

After upgrading the plugins, qutebrowser doesn't segfault anymore on youtube, and can play videos on _other_ sites.  However, youtube itself still doesn't work, it says "secure connection setup failed" and "unacceptable TLS certificate".

How to reproduce:
`GST_DEBUG=5 GST_DEBUG_NO_COLOR=1 GNUTLS_DEBUG_LEVEL=5 ./result/bin/qutebrowser --temp-basedir https://www.youtube.com/watch\?v=GOXjtR4N524`

Relevant log output:
`gnutls[5]: REC[0x7f19e80137e0]: Sent Packet[2] Alert(21) in epoch 1 and length: 31`
`0:00:00.491417269 23875      0x37fb450 INFO             souphttpsrc gstsouphttpsrc.c:1322:gst_soup_http_src_finished_cb:<source> finished, io status: 1`
`0:00:00.491455005 23875      0x37fb450 WARN             souphttpsrc gstsouphttpsrc.c:1556:gst_soup_http_src_parse_status:<source> error: Secure connection setup failed.`
`0:00:00.491459709 23875      0x37fb450 WARN             souphttpsrc gstsouphttpsrc.c:1556:gst_soup_http_src_parse_status:<source> error: Unacceptable TLS certificate (6), URL: https://r8---sn-bvvbax-8pxs.googlevideo.com/videoplayback?fexp=9413142%2C9416126%2C9417740%2C9419451%2C9420096%2C9420452%2C9422541%2C9422596%2C9423662%2C9424114%2C9424777%2C9425078%2C9425382%2C9426480%2C9426874%2C9426906&ratebypass=yes&mm=31&ipbits=0&mn=sn-bvvbax-8pxs&itag=18&dur=2807.756&initcwndbps=1065000&id=o-AKgrurCqeWvsG0GMU9VIz5I4LfGoLwwxK2U8fB2YuEiN&pl=16&source=youtube&mv=m&mime=video%2Fmp4&ms=au&signature=894F669541AA4A8C1815943139D63FC8452409D0.CF6FA534C0E7A58F7FFDD61116706119FB725DD4&lmt=1415400005735118&ip=84.112.114.160&upn=Q_rV2f3ycPg&mt=1452420191&expire=1452441939&requiressl=yes&sver=3&sparams=dur%2Cid%2Cinitcwndbps%2Cip%2Cipbits%2Citag%2Clmt%2Cmime%2Cmm%2Cmn%2Cms%2Cmv%2Cpl%2Cratebypass%2Crequiressl%2Csource%2Cupn%2Cexpire&key=yt6&cpn=oEF_qqB7ZGxWTRDl&ptk=All3Media&oid=RdtVKdmbznqbJP7pYackwQ&pltype=contentugc&c=WEB&cver=html5, Redirect to: (NULL)`

Videos over https do work on other sites, it's just youtube where it fails with this TLS error.  I can fetch the url from the log file just fine using wget, curl, and gnutls-cli, so it doesn't seem to be a missing certificate.

AFAICT, gstreamer uses libsoup internally to handle https.  Are there any required build inputs, environment variables, etc. that I am missing?

Any ideas?

cc @lethalman @ttuegel @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12295
base-commit: 4a860b8fbfb264d5a754f59113b23e4093a51b7a
