From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: disable telemetry
Date: Fri, 07 Feb 2020 21:07:16 +0000
Message-ID: <79478.c583612441@nixpkgs.nixlore.dev>
In-Reply-To: <79478@nixpkgs.nixlore.dev>
References: <79478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79478#issuecomment-583612441
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example runs:

# Telemetry enabled

Output edited to improve readability.

Note that they assign unique values to:

- requestId
- installationId
- sessionId
```
 ./result-with-telemetry/bin/sam init --debug
Telemetry endpoint configured to be https://aws-serverless-tools-telemetry.us-west-2.amazonaws.com/metrics
Which template source would you like to use?
	1 - AWS Quick Start Templates
	2 - Custom Template Location
Choice: ^C
Sending Telemetry: {'metrics': 
 [
     {'commandRun': 
      {'awsProfileProvided': False, 
       'debugFlagProvided': True, 
       'region': '',
       'commandName': 'sam init', 
       'duration': 6709, 
       'exitReason': 'Abort', 
       'exitCode': 255, 
       'requestId': '<REDACTED>',
       'installationId': '<REDACTED>',
       'sessionId': '<REDACTED>',
       'executionEnvironment': 'CLI', 
       'pyversion': '3.7.6',
       'samcliVersion': '0.40.0'}
     }
 ]
}
HTTPSConnectionPool(host='aws-serverless-tools-telemetry.us-west-2.amazonaws.com', port=443): Read timed out. (read timeout=0.1)
Aborted!
```
# Telemetry disabled
```
 ./result-no-telemetry/bin/sam init --debug
Which template source would you like to use?
	1 - AWS Quick Start Templates
	2 - Custom Template Location
Choice: ^C
Aborted!
```
