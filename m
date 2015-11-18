From: "aloiscochard" <aloiscochard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python pykafka: init at 2.0.3
Date: Wed, 18 Nov 2015 22:00:26 +0000
Message-ID: <11134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11134
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to disable the tests as 5 failed (30 pass) with the following error:
```
==================================== ERRORS ====================================
___________ ERROR collecting tests/pykafka/test_balancedconsumer.py ____________
tests/pykafka/test_balancedconsumer.py:11: in <module>
    from pykafka.test.utils import get_cluster, stop_cluster
pykafka/test/utils.py:3: in <module>
    from pykafka.test.kafka_instance import KafkaInstance, KafkaConnection
pykafka/test/kafka_instance.py:30: in <module>
    from testinstances import utils
E   ImportError: No module named testinstances

```
I did a manual testing it by starting a client and receiving messages in a python interpreter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11134
base-commit: 6e0f641c383f615ee78f31d4fe9eb89fdf70971e
