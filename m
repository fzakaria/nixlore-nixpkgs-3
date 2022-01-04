From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 10:53:44 +0000
Message-ID: <78880.c1004708261@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004708261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source code between https://salsa.debian.org/mozilla-team/firefox/blob/43662dc37d3a4ee1d372ff6fd3edd6123da0b668/dom/media/webspeech/synth/speechd/SpeechDispatcherService.cpp https://salsa.debian.org/mozilla-team/firefox/-/blob/debian/95.0.1-1/dom/media/webspeech/synth/speechd/SpeechDispatcherService.cpp and is basically the same.

I tried enabling debugging with the following patch:
```patch
--- a/pkgs/development/libraries/speechd/default.nix
+++ b/pkgs/development/libraries/speechd/default.nix
@@ -107,6 +107,8 @@ in stdenv.mkDerivation rec {
     # ++ optional withIvona "--with-ivona"
   ;
 
+  NIX_CFLAGS_COMPILE = "-DLIBSPEECHD_DEBUG=1";
+
   postPatch = ''
     substituteInPlace config/speechd.conf --replace "DefaultModule espeak" "DefaultModule ${selectedDefaultModule}"
     substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${svox}/share/pico/lang"
```
And it indeed looks promissing:
```
Debugging started
Initializing threads, condition variables and mutexes...
Executing command wo_mutex
Inside execute_command_with_reply
Inside spd_send_data_wo_mutex
Writing to socket
Getting reply in spd_events_handler
Written to socket
>> : |SET SELF CLIENT_NAME "who:firefox:web speech api"
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |208 OK CLIENT NAME SET
|

spd_send_data:	reply: 208 OK CLIENT NAME SET


ret_ok: err_code:	|208|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |208 OK CLIENT NAME SET
|

Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 208 OK CLIENT NAME SET


ret_ok: err_code:	|208|

Getting reply in spd_events_handler
Inside execute_command_with_reply
Inside spd_send_data_wo_mutex
Writing to socket
Written to socket
>> : |LIST SYNTHESIS_VOICES
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |321 ERR MODULE CANT REPORT VOICES
|

spd_send_data:	reply: 321 ERR MODULE CANT REPORT VOICES


ret_ok: err_code:	|321|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |321 ERR MODULE CANT REPORT VOICES
|

Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 321 ERR MODULE CANT REPORT VOICES


ret_ok: err_code:	|321|

spd_send_data:	reply: 321 ERR MODULE CANT REPORT VOICES


ret_ok: err_code:	|321|

Executing command wo_mutex
Inside execute_command_with_reply
Inside spd_send_data_wo_mutex
Writing to socket
Getting reply in spd_events_handler
Written to socket
>> : |SET SELF NOTIFICATION begin on
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |220 OK NOTIFICATION SET
|

spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |220 OK NOTIFICATION SET
|

Getting reply in spd_events_handler
Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Executing command wo_mutex
Inside execute_command_with_reply
Inside spd_send_data_wo_mutex
Writing to socket
Written to socket
>> : |SET SELF NOTIFICATION all on
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |220 OK NOTIFICATION SET
|

spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |220 OK NOTIFICATION SET
|

Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Executing command wo_mutex
Inside execute_command_with_reply
Inside spd_send_data_wo_mutex
Writing to socket
Getting reply in spd_events_handler
Written to socket
>> : |SET SELF NOTIFICATION end on
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |220 OK NOTIFICATION SET
|

spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |220 OK NOTIFICATION SET
|

Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Executing command wo_mutex
Inside execute_command_with_reply
Getting reply in spd_events_handler
Inside spd_send_data_wo_mutex
Writing to socket
Written to socket
>> : |SET SELF NOTIFICATION all on
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |220 OK NOTIFICATION SET
|

spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |220 OK NOTIFICATION SET
|

Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Executing command wo_mutex
Inside execute_command_with_reply
Inside spd_send_data_wo_mutex
Writing to socket
Getting reply in spd_events_handler
Written to socket
>> : |SET SELF NOTIFICATION cancel on
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |220 OK NOTIFICATION SET
|

spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |220 OK NOTIFICATION SET
|

Getting reply in spd_events_handler
Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Executing command wo_mutex
Inside execute_command_with_reply
Inside spd_send_data_wo_mutex
Writing to socket
Written to socket
>> : |SET SELF NOTIFICATION all on
|
Waiting for cond_reply_ready in spd_send_data_wo_mutex
<< : |220 OK NOTIFICATION SET
|

spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Condition for cond_reply_ready satisfied
Reading the reply in spd_send_data_wo_mutex threaded mode
<< : |220 OK NOTIFICATION SET
|

Returning from spd_send_data_wo_mutex
spd_send_data:	reply: 220 OK NOTIFICATION SET


ret_ok: err_code:	|220|

Getting reply in spd_events_handler
```
