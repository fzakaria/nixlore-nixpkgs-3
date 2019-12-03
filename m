From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.50 -> 5.51
Date: Tue, 03 Dec 2019 18:47:31 +0000
Message-ID: <69460.c561303414@nixpkgs.nixlore.dev>
In-Reply-To: <69460@nixpkgs.nixlore.dev>
References: <69460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69460#issuecomment-561303414
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread Actually with your latest commit the bluez testsuite seems to fail.

```
==================================
   bluez 5.52: ./test-suite.log
==================================

# TOTAL: 27
# PASS:  26
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: unit/test-midi
====================

**
ERROR:unit/test-midi.c:288:compare_events: assertion failed (ev1->data.ext.len == ev2->data.ext.len): (5 == 4)

Raw BLE packets read - init
Raw BLE packets read - setup
Raw BLE packets read - setup complete
Raw BLE packets read - run
Raw BLE packets read - test passed
Raw BLE packets read - teardown
Raw BLE packets read - teardown complete
Raw BLE packets read - done

Raw BLE packets SysEx read - init
Raw BLE packets SysEx read - setup
Raw BLE packets SysEx read - setup complete
Raw BLE packets SysEx read - run
Raw BLE packets SysEx read - test passed
Raw BLE packets SysEx read - teardown
Raw BLE packets SysEx read - teardown complete
Raw BLE packets SysEx read - done

ALSA Seq events to Raw BLE packets - init
ALSA Seq events to Raw BLE packets - setup
ALSA Seq events to Raw BLE packets - setup complete
ALSA Seq events to Raw BLE packets - run
ALSA Seq events to Raw BLE packets - test passed
ALSA Seq events to Raw BLE packets - teardown
ALSA Seq events to Raw BLE packets - teardown complete
ALSA Seq events to Raw BLE packets - done

ALSA SysEx events to Raw BLE packets - init
ALSA SysEx events to Raw BLE packets - setup
ALSA SysEx events to Raw BLE packets - setup complete
ALSA SysEx events to Raw BLE packets - run
Bail out! ERROR:unit/test-midi.c:288:compare_events: assertion failed (ev1->data.ext.len == ev2->data.ext.len): (5 == 4)
FAIL unit/test-midi (exit status: 134)

============================================================================
Testsuite summary for bluez 5.52
============================================================================
# TOTAL: 27
# PASS:  26
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
============================================================================
make[3]: *** [Makefile:10068: test-suite.log] Error 1
make[2]: *** [Makefile:10176: check-TESTS] Error 2
make[1]: *** [Makefile:10570: check-am] Error 2
make: *** [Makefile:10572: check] Error 2
builder for '/nix/store/saiyncn4rvx1f8mi13awvr3z0bqzkvph-bluez-5.52.drv' failed with exit code 2
```
