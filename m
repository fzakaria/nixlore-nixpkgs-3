From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone does not build
Date: Wed, 17 Aug 2016 08:02:02 +0000
Message-ID: <17793.c240341401@nixpkgs.nixlore.dev>
In-Reply-To: <17793@nixpkgs.nixlore.dev>
References: <17793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17793#issuecomment-240341401
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, linphone requires more fixes. Even when using mbedtls 1.3.17, I get:

```
linphonecall.c: In function 'linphone_call_init_audio_stream':
linphonecall.c:1942:5: error: implicit declaration of function 'audio_stream_enable_dtls' [-Werror=implicit-function-declaration]
     audio_stream_enable_dtls(call->audiostream,&params);
     ^
linphonecall.c: In function 'linphone_call_init_video_stream':
linphonecall.c:2052:6: error: implicit declaration of function 'video_stream_enable_dtls' [-Werror=implicit-function-declaration]
      video_stream_enable_dtls(call->videostream,&params);
      ^
linphonecall.c: In function 'linphone_call_start_audio_stream':
linphonecall.c:2538:6: error: implicit declaration of function 'media_stream_set_srtp_recv_key_b64' [-Werror=implicit-function-declaration]
      media_stream_set_srtp_recv_key_b64(&(call->audiostream->ms.sessions),stream->crypto[0].algo,stream->crypto[0].master_key);
      ^
linphonecall.c:2539:6: error: implicit declaration of function 'media_stream_set_srtp_send_key_b64' [-Werror=implicit-function-declaration]
      media_stream_set_srtp_send_key_b64(&(call->audiostream->ms.sessions),stream->crypto[0].algo,local_st_desc->crypto[crypto_idx].master_key);
      ^
linphonecall.c:2565:4: error: implicit declaration of function 'media_stream_session_encryption_mandatory_enable' [-Werror=implicit-function-declaration]
    media_stream_session_encryption_mandatory_enable(&call->audiostream->ms.sessions,linphone_core_is_media_encryption_mandatory(call->core));
    ^
linphonecall.c: In function 'linphone_call_start_video_stream':
linphonecall.c:2613:4: error: unknown type name 'VideoStreamDir'
    VideoStreamDir dir=VideoStreamSendRecv;
    ^
linphonecall.c:2613:23: error: 'VideoStreamSendRecv' undeclared (first use in this function)
    VideoStreamDir dir=VideoStreamSendRecv;
                       ^
linphonecall.c:2613:23: note: each undeclared identifier is reported only once for each function it appears in
linphonecall.c:2630:57: error: passing argument 2 of 'video_stream_set_native_window_id' makes pointer from integer without a cast [-Werror=int-conversion]
     video_stream_set_native_window_id(call->videostream,call->video_window_id);
                                                         ^
In file included from linphonecore.h:26:0,
                 from linphonecall.c:24:
/nix/store/5sjkyppg5mmi831g5dwikzkghy82z996-mediastreamer-2.12.1/include/mediastreamer2/mediastream.h:991:17: note: expected 'void *' but argument is of type 'long unsigned int'
 MS2_PUBLIC void video_stream_set_native_window_id(VideoStream *stream, void *id);
                 ^
linphonecall.c:2632:57: error: passing argument 2 of 'video_stream_set_native_window_id' makes pointer from integer without a cast [-Werror=int-conversion]
     video_stream_set_native_window_id(call->videostream,lc->video_window_id);
                                                         ^
In file included from linphonecore.h:26:0,
                 from linphonecall.c:24:
/nix/store/5sjkyppg5mmi831g5dwikzkghy82z996-mediastreamer-2.12.1/include/mediastreamer2/mediastream.h:991:17: note: expected 'void *' but argument is of type 'long unsigned int'
 MS2_PUBLIC void video_stream_set_native_window_id(VideoStream *stream, void *id);
                 ^
linphonecall.c:2634:66: error: passing argument 2 of 'video_stream_set_native_preview_window_id' makes pointer from integer without a cast [-Werror=int-conversion]
     video_stream_set_native_preview_window_id (call->videostream,lc->preview_window_id);
                                                                  ^
In file included from linphonecore.h:26:0,
                 from linphonecall.c:24:
/nix/store/5sjkyppg5mmi831g5dwikzkghy82z996-mediastreamer-2.12.1/include/mediastreamer2/mediastream.h:992:17: note: expected 'void *' but argument is of type 'long unsigned int'
 MS2_PUBLIC void video_stream_set_native_preview_window_id(VideoStream *stream, void *id);
                 ^
linphonecall.c:2639:10: error: 'VideoStreamRecvOnly' undeclared (first use in this function)
      dir=VideoStreamRecvOnly;
          ^
linphonecall.c:2641:10: error: 'VideoStreamSendOnly' undeclared (first use in this function)
      dir=VideoStreamSendOnly;
          ^
linphonecall.c: In function 'linphone_call_handle_stream_events':
linphonecall.c:3593:8: error: 'AudioStreamType' undeclared (first use in this function)
   case AudioStreamType:
        ^
linphonecall.c:3596:8: error: 'VideoStreamType' undeclared (first use in this function)
   case VideoStreamType:
        ^
linphonecall.c: In function 'linphone_call_get_native_video_window_id':
linphonecall.c:3913:10: error: return makes integer from pointer without a cast [-Werror=int-conversion]
   return video_stream_get_native_window_id(call->videostream);
          ^
linphonecall.c: In function 'linphone_call_set_native_video_window_id':
linphonecall.c:3923:56: error: passing argument 2 of 'video_stream_set_native_window_id' makes pointer from integer without a cast [-Werror=int-conversion]
   video_stream_set_native_window_id(call->videostream, id);
                                                        ^
In file included from linphonecore.h:26:0,
                 from linphonecall.c:24:
/nix/store/5sjkyppg5mmi831g5dwikzkghy82z996-mediastreamer-2.12.1/include/mediastreamer2/mediastream.h:991:17: note: expected 'void *' but argument is of type 'long unsigned int'
 MS2_PUBLIC void video_stream_set_native_window_id(VideoStream *stream, void *id);
                 ^
cc1: all warnings being treated as errors
make[4]: *** [Makefile:894: linphonecall.lo] Error 1
make[4]: Leaving directory '/tmp/nix-build-linphone-3.8.5.drv-0/linphone-3.8.5/coreapi'
make[3]: *** [Makefile:977: all-recursive] Error 1
make[3]: Leaving directory '/tmp/nix-build-linphone-3.8.5.drv-0/linphone-3.8.5/coreapi'
make[2]: *** [Makefile:670: all] Error 2
make[2]: Leaving directory '/tmp/nix-build-linphone-3.8.5.drv-0/linphone-3.8.5/coreapi'
make[1]: *** [Makefile:583: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-linphone-3.8.5.drv-0/linphone-3.8.5'
make: *** [Makefile:511: all] Error 2
builder for ‘/nix/store/mb3pip8yddd17wn7vmg48vl98wagjq7w-linphone-3.8.5.drv’ failed with exit code 2
error: build of ‘/nix/store/mb3pip8yddd17wn7vmg48vl98wagjq7w-linphone-3.8.5.drv’ failed
```
