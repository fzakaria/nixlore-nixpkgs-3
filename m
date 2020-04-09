From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3pystatus: pulseaudio module fails to work due to missing library error
Date: Thu, 09 Apr 2020 05:43:27 +0000
Message-ID: <84744.c611339964@nixpkgs.nixlore.dev>
In-Reply-To: <84744@nixpkgs.nixlore.dev>
References: <84744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84744#issuecomment-611339964
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce this. Could you provide a full example?
My steps to reproduce:
```
$ nix run nixpkgs.i3pystatus
$ cat /tmp/conf.py
from i3pystatus import Status
status = Status()
status.register("pulseaudio", format="{volume}",)
status.run()
$ i3pystatus -c /tmp/conf.py
{"version": 1, "click_events": true}                                                                                                                                                           
[                                                                                                                                                                                              
[{"full_text": "55", "name": "i3pystatus.pulseaudio.PulseAudio", "instance": "139680189508048", "markup": "none"}]                                                                             
,[{"full_text": "55", "name": "i3pystatus.pulseaudio.PulseAudio", "instance": "139680189508048", "markup": "none"}]                                                                            
,[{"full_text": "55", "name": "i3pystatus.pulseaudio.PulseAudio", "instance": "139680189508048", "markup": "none"}]                                                                            
,[{"full_text": "49", "name": "i3pystatus.pulseaudio.PulseAudio", "instance": "139680189508048", "markup": "none"}]                                                                            
,[{"full_text": "49", "name": "i3pystatus.pulseaudio.PulseAudio", "instance": "139680189508048", "markup": "none"}]                                                                            
,[{"full_text": "42", "name": "i3pystatus.pulseaudio.PulseAudio", "instance": "139680189508048", "markup": "none"}]
,[{"full_text": "42", "name": "i3pystatus.pulseaudio.PulseAudio", "instance": "139680189508048", "markup": "none"}]
^C
```
Are you sure you use `i3pystatus` as interpreter inside your `i3bar` configuration?
