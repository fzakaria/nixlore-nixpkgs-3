From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-sound-recorder: 3.28.1 -> 3.28.2
Date: Thu, 17 Jan 2019 21:02:39 +0000
Message-ID: <54206.c455330872@nixpkgs.nixlore.dev>
In-Reply-To: <54206@nixpkgs.nixlore.dev>
References: <54206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54206#issuecomment-455330872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, crashes for me when I try to play a recording:

```
** (org.gnome.SoundRecorder:22484): CRITICAL **: 21:58:25.769: g_object_info_get_n_fields: assertion 'info != NULL' failed
**
Gjs:ERROR:gi/object.cpp:481:bool ObjectInstance::field_getter_impl(JSContext*, JS::HandleObject, JS::HandleString, JS::MutableHandleValue): assertion failed: (field)
fish: “result/bin/gnome-sound-recorder” terminated by signal SIGABRT (Abort)
```

but at least it no longer crashes at start-up (probably unnoticed when we upgraded gjs):

```
(org.gnome.SoundRecorder:23787): Gjs-CRITICAL **: 21:59:29.293: JS ERROR: SyntaxError: missing ) after catch @ resource:///org/gnome/SoundRecorder/js/listview.js:114
```
