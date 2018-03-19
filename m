From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mycroft: init at 0.9.19 [WIP]
Date: Mon, 19 Mar 2018 17:58:55 +0000
Message-ID: <36248.c374307913@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248#issuecomment-374307913
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm excited about this PR. I have some questions:

* What does the `mycroft-cli` actually do? Does it run a mycroft instance, so am I able to use this for a first test of mycroft?
* What STT engine is used by this package as default? I don't want any $bigCorp to listen, so does this use the mozilla speech recognition system on my own hardware without accessing the internet? If not, maybe this would be a nice idea as a package/service parameter/option.

---

I get (from `mycroft-voice`):

```
Exception in thread Thread-15:
Traceback (most recent call last):
  File "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/threading.py", line 801, in __bootstrap_inner
    self.run()
  File "/nix/store/p3v2cbsczdhn494s4bq2j7a5hjn2g38p-mycroft-0.9.19/lib/python2.7/site-packages/mycroft/client/speech/listener.py", line 58, in run
    audio = self.recognizer.listen(source, self.emitter)
  File "/nix/store/p3v2cbsczdhn494s4bq2j7a5hjn2g38p-mycroft-0.9.19/lib/python2.7/site-packages/mycroft/client/speech/mic.py", line 537, in listen
    play_wav(file)
  File "/nix/store/p3v2cbsczdhn494s4bq2j7a5hjn2g38p-mycroft-0.9.19/lib/python2.7/site-packages/mycroft/util/__init__.py", line 86, in play_wav
    return subprocess.Popen(play_wav_cmd)
  File "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/subprocess.py", line 1025, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory
```

When saying `Hey mycroft`.

---

I also get

```
19:10:52.260 - __main__:download_skills:338 - ERROR - Unable to invoke Mycroft Skill Manager: /nix/store/p3v2cbsczdhn494s4bq2j7a5hjn2g38p-mycroft-0.9.19/msm/msm
```

from `mycroft-skills`.

(I started each mycroft module individually from the `./result` directory, I did not install it in my system or rebuild my system with it).

---

I just noticed that mycroft created a directory with the name `1{HOME:-` in my nixpkgs directory. That is propably a bug in the package.
