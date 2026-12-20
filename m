From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: 3.0.2 -> 3.0.3
Date: Sun, 20 Dec 2026 17:40:11 +0000
Message-ID: <604981.c7891402291@nixpkgs.nixlore.dev>
In-Reply-To: <604981@nixpkgs.nixlore.dev>
References: <604981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604981#issuecomment-7891402291
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220174011.W0uavPuKbKaMpqeNIBqmxfjQ0TznPTuhom-d_lfMVDY@z>

A test defined in passthru.tests did not pass:
```sh
vm-test-run-geoserver> [82.47s] machine: waiting for success: curl --fail --connect-timeout 2 http://localhost:8090/geoserver 2>&1
vm-test-run-geoserver> [143.87s] !!! Test "Geoserver can be run as a service. Some Extensions are available." failed with error: "action timed out after 60.36 seconds (timeout=60.0)"
vm-test-run-geoserver> [143.87s] !!! Traceback (most recent call last):
vm-test-run-geoserver> [143.87s] !!!   File "<string>", line 58, in <module>
vm-test-run-geoserver> [143.87s] !!!     with running_geoserver_service():
vm-test-run-geoserver> [143.87s] !!!   File "<string>", line 27, in running_geoserver_service
vm-test-run-geoserver> [143.87s] !!!     machine.wait_until_succeeds(f"{CURL_CMD} {BASE_URL_SERVICE} 2>&1", timeout=60)
vm-test-run-geoserver> [143.87s] !!!
vm-test-run-geoserver> [143.87s] !!! RequestedAssertionFailed: action timed out after 60.36 seconds (timeout=60.0)
```
